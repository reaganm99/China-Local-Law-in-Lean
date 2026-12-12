import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文
第三十四条　在化龙山保护区区域内开展本条例第十四条、第十五条规定的活动，未采取必要措施避免或者减少对自然生态系统、生态廊道、重要栖息地以及自然和人文景观的不利影响的，由县级以上人民政府林业、自然资源、生态环境、水行政、农业农村等有关部门按照职责分工责令改正，可以处十万元以下的罚款；造成生态破坏的，责令限期修复或者采取其他补救措施，相关活动在核心保护区开展的，处十万元以上五十万元以下的罚款，在一般控制区开展的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081819fad31e2019feae62c87003f := inBand 5000000 20000000
theorem rule_ff8081819fad31e2019feae62c87003f (fen : Nat) :
    fine_ff8081819fad31e2019feae62c87003f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819fad31e2019feae62c87003f 4999999, fine_ff8081819fad31e2019feae62c87003f 5000000, fine_ff8081819fad31e2019feae62c87003f 20000000, fine_ff8081819fad31e2019feae62c87003f 20000001) =
    (false, true, true, false) := by decide

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文
第三十二条　违反本条例规定，擅自设置、移动、涂改或者损毁历史文化街区标志牌的，由市、县（市、区）人民政府历史文化街区保护主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181915044450191971b88841abf := inBand 1000000 5000000
theorem rule_ff808181915044450191971b88841abf (fen : Nat) :
    fine_ff808181915044450191971b88841abf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181915044450191971b88841abf 999999, fine_ff808181915044450191971b88841abf 1000000, fine_ff808181915044450191971b88841abf 5000000, fine_ff808181915044450191971b88841abf 5000001) =
    (false, true, true, false) := by decide

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文
第二十三条　违反本办法规定，餐饮服务经营者未主动对消费者进行反餐饮浪费提示提醒的，由市、县（市、区）市场监督管理部门或者市、县（市、区）地方人民政府指定的部门责令改正，给予警告。
违反本办法规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市、县（市、区）市场监督管理部门或者市、县（市、区）地方人民政府指定的部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
违反本办法规定，餐饮生产经营者在餐饮生产经营过程中造成严重食品浪费的，由市、县（市、区）市场监督管理部门或者市、县（市、区）人民政府指定的部门责令改正，拒不改正的，处五千元以上五万元以下罚款。
广播电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181907351a501914ef87b94278b := inBand 1000000 10000000
theorem rule_ff808181907351a501914ef87b94278b (fen : Nat) :
    fine_ff808181907351a501914ef87b94278b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181907351a501914ef87b94278b 999999, fine_ff808181907351a501914ef87b94278b 1000000, fine_ff808181907351a501914ef87b94278b 10000000, fine_ff808181907351a501914ef87b94278b 10000001) =
    (false, true, true, false) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第十五条　城市排水与污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。竣工验收合格的，方可交付使用，并自竣工验收合格之日起十五日内，将竣工验收报告及相关资料报住房和城乡建设主管部门备案；未经验收或验收不合格的，不得交付使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819fad4019019feae649c51b06 := remaining .day 15
theorem rule_ff8081819fad4019019feae649c51b06 (used : Nat) :
    (∃ r : Int, left_ff8081819fad4019019feae649c51b06 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819fad4019019feae649c51b06 .day 14, left_ff8081819fad4019019feae649c51b06 .day 15, left_ff8081819fad4019019feae649c51b06 .day 16, left_ff8081819fad4019019feae649c51b06 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文
第十条　养犬人应当自取得犬只免疫证明之日起十五日内，向所在地县级公安机关申请办理养犬登记，养犬登记证有效期为一年。
未经登记，不得养犬。
期限余量 · 「自取得犬只免疫证明之日起十五日内」
-/
def left_ff80818199e72c4f019a28eeb5280281 := remaining .day 15
theorem rule_ff80818199e72c4f019a28eeb5280281 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a28eeb5280281 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72c4f019a28eeb5280281 .day 14, left_ff80818199e72c4f019a28eeb5280281 .day 15, left_ff80818199e72c4f019a28eeb5280281 .day 16, left_ff80818199e72c4f019a28eeb5280281 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文
第四十四条　居家养老服务机构有下列行为之一的，由市、县（市、区）民政部门责令改正，给予警告；情节严重的，处三千元以上三万元以下罚款：
（一）未按照规定开展入院评估的；
（二）未与老年人或者其代理人签订服务合同，或者未按照合同约定提供服务的；
（三）未按照有关强制性国家标准提供服务的；
（四）利用居家养老服务机构的设施开展与养老服务无关活动的；
（五）未按照规定预防和处置突发事件的；
（六）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（七）向负责监督检查的相关部门隐瞒有关情况、提供虚假材料或者拒绝提供真实材料的；
（八）法律法规规定的其他违法行为。
前款规定的行为，侵害老年人合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081819f12cdb7019f26dae1fe7841 := inBand 300000 3000000
theorem rule_ff8081819f12cdb7019f26dae1fe7841 (fen : Nat) :
    fine_ff8081819f12cdb7019f26dae1fe7841 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819f12cdb7019f26dae1fe7841 299999, fine_ff8081819f12cdb7019f26dae1fe7841 300000, fine_ff8081819f12cdb7019f26dae1fe7841 3000000, fine_ff8081819f12cdb7019f26dae1fe7841 3000001) =
    (false, true, true, false) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第二十条　牌匾标识设置人搬迁、变更、歇业、解散或者被注销的，应当自搬迁、变更、歇业、解散或者被注销之日起七日内自行拆除原牌匾标识，并将载体恢复原状。
期限余量 · 「自搬迁、变更、歇业、解散或者被注销之日起七日内」
-/
def left_ff80818190734f1d01914efb115c715a := remaining .day 7
theorem rule_ff80818190734f1d01914efb115c715a (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d01914efb115c715a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818190734f1d01914efb115c715a .day 6, left_ff80818190734f1d01914efb115c715a .day 7, left_ff80818190734f1d01914efb115c715a .day 8, left_ff80818190734f1d01914efb115c715a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文
第四十六条　违反本条例第二十八条第二款、第二十九条第一款规定，城镇污水集中处理设施的运营单位或者污泥处理处置单位，处理处置后的污泥不符合国家标准，或者对污泥去向等未进行记录的，由住房和城乡建设行政主管部门责令限期采取治理措施，给予警告；造成严重后果的，处十万元以上二十万元以下的罚款；逾期不采取治理措施的，住房和城乡建设行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_ff8081819fad31e2019feae63d750041 := inBand 10000000 20000000
theorem rule_ff8081819fad31e2019feae63d750041 (fen : Nat) :
    fine_ff8081819fad31e2019feae63d750041 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819fad31e2019feae63d750041 9999999, fine_ff8081819fad31e2019feae63d750041 10000000, fine_ff8081819fad31e2019feae63d750041 20000000, fine_ff8081819fad31e2019feae63d750041 20000001) =
    (false, true, true, false) := by decide

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文
第三十三条　违反本条例第二十五条第九、十项规定行为之一的，构成犯罪的，依照刑法的有关规定追究刑事责任；尚不够刑事处罚，且防洪法未作规定的，由汉阴县人民政府水行政主管部门依据职权，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819aedd63e019b2157be50648e := inBand 1000000 5000000
theorem rule_ff8081819aedd63e019b2157be50648e (fen : Nat) :
    fine_ff8081819aedd63e019b2157be50648e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819aedd63e019b2157be50648e 999999, fine_ff8081819aedd63e019b2157be50648e 1000000, fine_ff8081819aedd63e019b2157be50648e 5000000, fine_ff8081819aedd63e019b2157be50648e 5000001) =
    (false, true, true, false) := by decide

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文
第二十条　对未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819fad4019019feae5a39a1af1 := inBand 1000000 5000000
theorem rule_ff8081819fad4019019feae5a39a1af1 (fen : Nat) :
    fine_ff8081819fad4019019feae5a39a1af1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819fad4019019feae5a39a1af1 999999, fine_ff8081819fad4019019feae5a39a1af1 1000000, fine_ff8081819fad4019019feae5a39a1af1 5000000, fine_ff8081819fad4019019feae5a39a1af1 5000001) =
    (false, true, true, false) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第三十九条　业主委员会主任资格终止的，由业主委员会成员从副主任中推选主任；副主任资格终止的，由业主委员会成员从其他委员中推选副主任；业主委员会委员资格终止的，由候补委员按照得票数从高到低依次递补。业主委员会应当及时在物业服务区域内显著位置公告成员的变更情况。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的有关资料、印章等物品交回业主委员会。
期限余量 · 「自终止之日起三日内」
-/
def left_ff80818187c29620018828f0d8f37825 := remaining .day 3
theorem rule_ff80818187c29620018828f0d8f37825 (used : Nat) :
    (∃ r : Int, left_ff80818187c29620018828f0d8f37825 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818187c29620018828f0d8f37825 .day 2, left_ff80818187c29620018828f0d8f37825 .day 3, left_ff80818187c29620018828f0d8f37825 .day 4, left_ff80818187c29620018828f0d8f37825 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文
第二十六条　违反本条例第十二条规定的，按照下列规定予以处罚：
（一）非法开山、采石、挖砂、取土，对硒资源造成破坏的，由县级以上人民政府自然资源行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并依据有关法律法规处以罚款；
（二）未经批准擅自取水或者未依照批准的取水许可规定条件取水的，由县级以上人民政府水行政主管部门依据职权，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，依法吊销其取水许可证；
（三）向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣的，由县级以上人民政府生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，对直接负责的主管人员和其他直接责任人员依法追究责任；有违法所得的，没收违法所得；
（四）非法建设工业固体废物集中贮存、处置的设施、场所和生活垃圾填埋场的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期改正，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819fad4019019feae5c7101af3 := inBand 2000000 10000000
theorem rule_ff8081819fad4019019feae5c7101af3 (fen : Nat) :
    fine_ff8081819fad4019019feae5c7101af3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819fad4019019feae5c7101af3 1999999, fine_ff8081819fad4019019feae5c7101af3 2000000, fine_ff8081819fad4019019feae5c7101af3 10000000, fine_ff8081819fad4019019feae5c7101af3 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
