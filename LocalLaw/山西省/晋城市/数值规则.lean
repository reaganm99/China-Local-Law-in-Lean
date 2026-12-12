import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文
第四十条　交通运输主管部门应当建立完善投诉、举报受理和处理制度，公布投诉、举报方式。
交通运输主管部门受理投诉举报后，应当自受理之日起二十个工作日内，将处理意见答复投诉举报人。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_4028abcc612777930161282ad6086dc7 := remaining .workday 20
theorem rule_4028abcc612777930161282ad6086dc7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ad6086dc7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161282ad6086dc7 .workday 19, left_4028abcc612777930161282ad6086dc7 .workday 20, left_4028abcc612777930161282ad6086dc7 .workday 21, left_4028abcc612777930161282ad6086dc7 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文
第六十条　违反本条例规定，单位或者个人采用虚报、冒领等手段，骗取政府养老服务补助、补贴、奖励的，由市、县（市、区）人民政府有关部门责令改正，追回违反规定使用、骗取的有关资金，给予警告，没收违法所得，并处被骗取有关资金百分之十以上百分之五十以下的罚款或者被违规使用有关资金百分之十以上百分之三十以下的罚款;对直接负责的主管人员和其他直接责任人员处三千元以上五万元以下的罚款。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_ff80808177e75f880177fc6c205c1727 := inBand 300000 5000000
theorem rule_ff80808177e75f880177fc6c205c1727 (fen : Nat) :
    fine_ff80808177e75f880177fc6c205c1727 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_ff80808177e75f880177fc6c205c1727 299999, fine_ff80808177e75f880177fc6c205c1727 300000, fine_ff80808177e75f880177fc6c205c1727 5000000, fine_ff80808177e75f880177fc6c205c1727 5000001) =
    (false, true, true, false) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文
第二十三条　建房人取得宅基地用地审批和乡村建设规划许可后，应当在开工前向乡（镇）人民政府、街道办事处申请开工查验。乡（镇）人民政府或者街道办事处应当自收到申请之日起五日内完成开工查验。未经开工查验的，不得开工建设。
期限余量 · 「自收到申请之日起五日内」
-/
def left_ff8081817fc0f0f0017fd39125e55385 := remaining .day 5
theorem rule_ff8081817fc0f0f0017fd39125e55385 (used : Nat) :
    (∃ r : Int, left_ff8081817fc0f0f0017fd39125e55385 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817fc0f0f0017fd39125e55385 .day 4, left_ff8081817fc0f0f0017fd39125e55385 .day 5, left_ff8081817fc0f0f0017fd39125e55385 .day 6, left_ff8081817fc0f0f0017fd39125e55385 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文
第四十九条　擅自拆除、改装、迁移居民二次供水设施的，由城市供水行政主管部门责令限期改正，并处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_ff8081818d736ac1018dd3fe11fc5d47 := inBand 300000 3000000
theorem rule_ff8081818d736ac1018dd3fe11fc5d47 (fen : Nat) :
    fine_ff8081818d736ac1018dd3fe11fc5d47 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818d736ac1018dd3fe11fc5d47 299999, fine_ff8081818d736ac1018dd3fe11fc5d47 300000, fine_ff8081818d736ac1018dd3fe11fc5d47 3000000, fine_ff8081818d736ac1018dd3fe11fc5d47 3000001) =
    (false, true, true, false) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文
第三十七条　违反本条例第二十条规定，未经批准擅自侵占城市绿地的，责令限期改正、恢复原状，并处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8080816fbc57c10171066187cb777a := inBand 1000000 3000000
theorem rule_ff8080816fbc57c10171066187cb777a (fen : Nat) :
    fine_ff8080816fbc57c10171066187cb777a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c10171066187cb777a 999999, fine_ff8080816fbc57c10171066187cb777a 1000000, fine_ff8080816fbc57c10171066187cb777a 3000000, fine_ff8080816fbc57c10171066187cb777a 3000001) =
    (false, true, true, false) := by decide

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文
第三十三条　违反本条例第十六条规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由住房城乡建设主管部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080817486163e01748a948df60337 := inBand 1000000 10000000
theorem rule_ff8080817486163e01748a948df60337 (fen : Nat) :
    fine_ff8080817486163e01748a948df60337 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080817486163e01748a948df60337 999999, fine_ff8080817486163e01748a948df60337 1000000, fine_ff8080817486163e01748a948df60337 10000000, fine_ff8080817486163e01748a948df60337 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文
第二十五条　违反本条例规定，擅自进行开山、采矿、采石、采砂、钻探的，由县（市、区）国土资源行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，国土资源行政主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_2c90e5b9692e825301694bc332f01e33 := inBand 5000000 10000000
theorem rule_2c90e5b9692e825301694bc332f01e33 (fen : Nat) :
    fine_2c90e5b9692e825301694bc332f01e33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5b9692e825301694bc332f01e33 4999999, fine_2c90e5b9692e825301694bc332f01e33 5000000, fine_2c90e5b9692e825301694bc332f01e33 10000000, fine_2c90e5b9692e825301694bc332f01e33 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文
第三十二条　违反本条例规定，在禁止吸烟的场所内吸烟的，由城市管理行政执法部门责令改正，可以并处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_2c90e5ba692e7f820169465f94401a8f := inBand 5000 50000
theorem rule_2c90e5ba692e7f820169465f94401a8f (fen : Nat) :
    fine_2c90e5ba692e7f820169465f94401a8f fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_2c90e5ba692e7f820169465f94401a8f 4999, fine_2c90e5ba692e7f820169465f94401a8f 5000, fine_2c90e5ba692e7f820169465f94401a8f 50000, fine_2c90e5ba692e7f820169465f94401a8f 50001) =
    (false, true, true, false) := by decide

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文
第二十七条　停车场向社会提供停车服务并收取费用的，经营管理者应当自投入使用之日起十五日内，持下列资料向停车管理主管部门进行备案：
（一）营业执照；
（二）合法使用场地的材料；
（三）交通组织图，包括出入口、标志标线、停车泊位、交通设施设置等内容；
（四）停车计费和信息系统设置说明、停车设施设备清单；
（五）经营、服务、安全管理制度；
（六）法律、法规规定的其他资料。
备案事项发生变更的，经营管理者应当自变更之日起十五日内向停车管理主管部门重新备案。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff808181844232f7018518dffcb355c4 := remaining .day 15
theorem rule_ff808181844232f7018518dffcb355c4 (used : Nat) :
    (∃ r : Int, left_ff808181844232f7018518dffcb355c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844232f7018518dffcb355c4 .day 14, left_ff808181844232f7018518dffcb355c4 .day 15, left_ff808181844232f7018518dffcb355c4 .day 16, left_ff808181844232f7018518dffcb355c4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文
第三十八条　违反本条例第二十五条、第二十六条、第二十七条规定，损毁、盗窃、占用或者擅自关闭、拆除、迁移农村生活垃圾收集、污水处理和公共卫生厕所设施、设备的或者改变其使用性质和内部结构的，由县（市、区）人民政府建设主管部门或者公安机关责令限期改正，并处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8080816fbc57c1017106674e6377f9 := inBand 200000 1000000
theorem rule_ff8080816fbc57c1017106674e6377f9 (fen : Nat) :
    fine_ff8080816fbc57c1017106674e6377f9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816fbc57c1017106674e6377f9 199999, fine_ff8080816fbc57c1017106674e6377f9 200000, fine_ff8080816fbc57c1017106674e6377f9 1000000, fine_ff8080816fbc57c1017106674e6377f9 1000001) =
    (false, true, true, false) := by decide

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文
第五十一条　违反本条例规定，擅自在引调水工程保护范围内从事爆破、打井、采石、取土等活动的，由市、县（市、区）人民政府水行政主管部门责令停止违法行为，赔偿损失，限期采取补救措施，并处一万元以上五万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0931019305955d3c7780 := inBand 1000000 5000000
theorem rule_ff808181927f0931019305955d3c7780 (fen : Nat) :
    fine_ff808181927f0931019305955d3c7780 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0931019305955d3c7780 999999, fine_ff808181927f0931019305955d3c7780 1000000, fine_ff808181927f0931019305955d3c7780 5000000, fine_ff808181927f0931019305955d3c7780 5000001) =
    (false, true, true, false) := by decide

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文
第二十四条　违反本条例规定，擅自移动湿地公园界桩（碑）的，由界桩（碑）所在县（市、区）人民政府林业草原主管部门责令改正，处五百元以上一千元以下罚款；擅自破坏湿地公园界桩（碑）的，由界桩（碑）所在县（市、区）人民政府林业草原主管部门责令改正，处一千元以上两千元以下罚款。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def fine_ff8081818a22132f018a83b1a6917275 := inBand 100000 200000
theorem rule_ff8081818a22132f018a83b1a6917275 (fen : Nat) :
    fine_ff8081818a22132f018a83b1a6917275 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081818a22132f018a83b1a6917275 99999, fine_ff8081818a22132f018a83b1a6917275 100000, fine_ff8081818a22132f018a83b1a6917275 200000, fine_ff8081818a22132f018a83b1a6917275 200001) =
    (false, true, true, false) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文
第十八条　业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会委员中推选业主委员会主任和副主任，并在推选完成之日起三日内，在物业管理区域内显著位置公示业主委员会主任、副主任和其他委员的名单。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff80818186024e960186058093f80739 := remaining .day 7
theorem rule_ff80818186024e960186058093f80739 (used : Nat) :
    (∃ r : Int, left_ff80818186024e960186058093f80739 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818186024e960186058093f80739 .day 6, left_ff80818186024e960186058093f80739 .day 7, left_ff80818186024e960186058093f80739 .day 8, left_ff80818186024e960186058093f80739 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文
第五十六条　违反本条例第四十三条规定的，由市、县（市、区）人民政府确定的生活垃圾分类管理部门责令改正，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff80808177e75f880177f733dcad0f08 := inBand 3000000 10000000
theorem rule_ff80808177e75f880177f733dcad0f08 (fen : Nat) :
    fine_ff80808177e75f880177f733dcad0f08 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880177f733dcad0f08 2999999, fine_ff80808177e75f880177f733dcad0f08 3000000, fine_ff80808177e75f880177f733dcad0f08 10000000, fine_ff80808177e75f880177f733dcad0f08 10000001) =
    (false, true, true, false) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文
第十七条　已注册登记的电动车所有权发生转移的，当事人应当自车辆交付之日起三十日内携带双方身份证明、车辆及其号牌、行驶证，向公安机关交通管理部门申请办理转移登记。
期限余量 · 「自车辆交付之日起三十日内」
-/
def left_ff808081752b7d43017693b10c1825e6 := remaining .day 30
theorem rule_ff808081752b7d43017693b10c1825e6 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017693b10c1825e6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d43017693b10c1825e6 .day 29, left_ff808081752b7d43017693b10c1825e6 .day 30, left_ff808081752b7d43017693b10c1825e6 .day 31, left_ff808081752b7d43017693b10c1825e6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文
第二十二条　非本市登记的维护保养单位在本市首次开展电梯维护保养业务前，应当将单位名称、负责人、资质、住所、作业人员、应急救援电话等信息告知市市场监督管理部门；相关信息发生变更的，应当自变更之日起十日内告知市市场监督管理部门。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081818c24df58018cce861293670a := remaining .day 10
theorem rule_ff8081818c24df58018cce861293670a (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cce861293670a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818c24df58018cce861293670a .day 9, left_ff8081818c24df58018cce861293670a .day 10, left_ff8081818c24df58018cce861293670a .day 11, left_ff8081818c24df58018cce861293670a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
