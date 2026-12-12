import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文
第三十九条　违反本条例第十二条规定，侵占、损坏、擅自拆除、擅自关闭乡村卫生公厕、垃圾和污水处理等乡村清洁设施或者擅自改变其用途的，由乡镇人民政府或者其委托的乡镇综合执法机构责令恢复原状，对单位可以并处一千元以上一万元以下罚款，对个人可以并处十元以上一百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127dae31f19c3 := inBand 100000 1000000
theorem rule_4028abcc61277793016127dae31f19c3 (fen : Nat) :
    fine_4028abcc61277793016127dae31f19c3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127dae31f19c3 99999, fine_4028abcc61277793016127dae31f19c3 100000, fine_4028abcc61277793016127dae31f19c3 1000000, fine_4028abcc61277793016127dae31f19c3 1000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文
第三十条　违反本条例第十四条第二款规定，擅自移动、破坏平陆运河保护标志的，由平陆运河沿线设区的市、县级人民政府确定的部门责令恢复原状，可以处三百元以上一千元以下罚款；擅自移动、破坏安全设施的，责令恢复原状，可以处一千元以上五千元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f127601949205af0622a2 := inBand 100000 500000
theorem rule_ff808181927f127601949205af0622a2 (fen : Nat) :
    fine_ff808181927f127601949205af0622a2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f127601949205af0622a2 99999, fine_ff808181927f127601949205af0622a2 100000, fine_ff808181927f127601949205af0622a2 500000, fine_ff808181927f127601949205af0622a2 500001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十九条　违反本条例第三十四条规定，未接入城镇污水管网的高速公路服务区、机场等相对封闭区域未建设或者未正常运行相应的污水处理设施的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8080816fbc57c101707bd50bdb0699 := inBand 10000000 50000000
theorem rule_ff8080816fbc57c101707bd50bdb0699 (fen : Nat) :
    fine_ff8080816fbc57c101707bd50bdb0699 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8080816fbc57c101707bd50bdb0699 9999999, fine_ff8080816fbc57c101707bd50bdb0699 10000000, fine_ff8080816fbc57c101707bd50bdb0699 50000000, fine_ff8080816fbc57c101707bd50bdb0699 50000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文
第六十七条　违反本条例第十九条第三款规定，在山体保护范围内进行滥采乱挖等侵占、破坏山体活动的，由县级以上人民政府有关部门依照相关法律、行政法规的规定予以处理；法律、行政法规未作规定的，由县级以上人民政府自然资源、生态环境等主管部门按照职责分工，责令改正并限期修复治理，没收违法所得和直接用于违法活动的设备、工具；逾期未修复治理，违法所得十万元以上的，并处违法所得十倍以上二十倍以下罚款；违法所得不足十万元的，并处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081818d736ac1018d7833878f1705 := inBand 10000000 100000000
theorem rule_ff8081818d736ac1018d7833878f1705 (fen : Nat) :
    fine_ff8081818d736ac1018d7833878f1705 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818d736ac1018d7833878f1705 9999999, fine_ff8081818d736ac1018d7833878f1705 10000000, fine_ff8081818d736ac1018d7833878f1705 100000000, fine_ff8081818d736ac1018d7833878f1705 100000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第七十四条　地方性法规、自治县的自治条例和单行条例自公布之日起三十日内，由自治区人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「自治县的自治条例和单行条例自公布之日起三十日内」
-/
def left_ff808181927f093101943ec144a45ae8 := remaining .day 30
theorem rule_ff808181927f093101943ec144a45ae8 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101943ec144a45ae8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f093101943ec144a45ae8 .day 29, left_ff808181927f093101943ec144a45ae8 .day 30, left_ff808181927f093101943ec144a45ae8 .day 31, left_ff808181927f093101943ec144a45ae8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文
第二十七条　县级以上人民政府应当鼓励和支持粮食仓储、加工、运输、物流产业园和批发市场等粮食流通基础设施建设和保护，引导社会力量投资建设粮食流通基础设施。
任何单位和个人不得侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，不得擅自改变其用途。因重大项目建设或者涉及粮食流通格局优化调整，确需拆除、迁移或者改变其用途的，组织拆除、迁移或者改变用途的单位应当征得相关粮食仓储单位同意，并事先经设施所在地人民政府粮食和储备主管部门逐级报告至自治区人民政府粮食和储备主管部门。
粮食仓储单位应当自拆除、迁移或者改变用途行为发生之日起三十个工作日内向所在地人民政府粮食和储备主管部门备案。
被拆除、迁移的政府投资建设的粮食流通基础设施，由所在地人民政府粮食和储备主管部门按照功能不降、先建后拆的原则统筹协调重建，确保辖区内粮食流通基础设施总量、布局及结构满足粮食安全需要。
期限余量 · 「自拆除、迁移或者改变用途行为发生之日起三十个工作日内」
-/
def left_ff8081819c46fcc5019c552788655fc6 := remaining .workday 30
theorem rule_ff8081819c46fcc5019c552788655fc6 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c552788655fc6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819c46fcc5019c552788655fc6 .workday 29, left_ff8081819c46fcc5019c552788655fc6 .workday 30, left_ff8081819c46fcc5019c552788655fc6 .workday 31, left_ff8081819c46fcc5019c552788655fc6 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第四十三条　在自治区行政区域内注册登记的网络食品交易第三方平台提供者，应当在取得自治区通信管理部门批准后三十日内，向自治区人民政府食品安全监督管理部门备案。
在自治区行政区域外注册登记的网络食品交易第三方平台提供者，应当在向自治区行政区域内的用户提供网络食品交易服务之日起三十日内，将其在自治区行政区域内的实际运营机构名称、地址、负责人、联系方式等相关信息向自治区人民政府食品安全监督管理部门备案。
通过自建网站交易的食品生产经营者，应当在取得通信管理部门批准后三十日内，向所在地设区的市、县级人民政府食品安全监督管理部门备案。
期限余量 · 「自治区行政区域内的用户提供网络食品交易服务之日起三十日内」
-/
def left_2c90e5b96904f8e501690df7db4d02ff := remaining .day 30
theorem rule_2c90e5b96904f8e501690df7db4d02ff (used : Nat) :
    (∃ r : Int, left_2c90e5b96904f8e501690df7db4d02ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96904f8e501690df7db4d02ff .day 29, left_2c90e5b96904f8e501690df7db4d02ff .day 30, left_2c90e5b96904f8e501690df7db4d02ff .day 31, left_2c90e5b96904f8e501690df7db4d02ff .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第五十七条　违反本条例规定，在饮用水水源一级保护区停泊油船和危险化学品船舶的，由海事管理机构责令驶离并给予警告；仍不驶离或者多次停泊的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127e210f120fd := inBand 200000 2000000
theorem rule_4028abcc61277793016127e210f120fd (fen : Nat) :
    fine_4028abcc61277793016127e210f120fd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127e210f120fd 199999, fine_4028abcc61277793016127e210f120fd 200000, fine_4028abcc61277793016127e210f120fd 2000000, fine_4028abcc61277793016127e210f120fd 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
