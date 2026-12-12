import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文
第十五条　县(市、区)人民政府应当自历史建筑保护名录公布之日起六十日内对历史建筑设置保护标志。
保护标志应当由市人民政府统一样式，并载明历史建筑的编号、名称、年代、基本情况、批准机关等内容。
任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
县(市、区)人民政府应当定期对保护标志进行更新。
期限余量 · 「自历史建筑保护名录公布之日起六十日内」
-/
def left_ff8081817e00906b017e33ae861b09c3 := remaining .day 60
theorem rule_ff8081817e00906b017e33ae861b09c3 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e33ae861b09c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817e00906b017e33ae861b09c3 .day 59, left_ff8081817e00906b017e33ae861b09c3 .day 60, left_ff8081817e00906b017e33ae861b09c3 .day 61, left_ff8081817e00906b017e33ae861b09c3 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文
第四十二条　有本条例第三十二条第一项至第三项行为的，由城市绿化行政主管部门责令改正或者责令停止侵害，可以并处五十元以上二百元以下罚款;情节严重的，可以并处二百元以上一千元以下罚款。
有本条例第三十二条第四项至第八项行为的，由城市绿化行政主管部门责令改正或者责令停止侵害，可以并处二百元以上一千元以下罚款;情节严重的，可以并处一千元以上五千元以下罚款。
违反本条例第三十二条规定，造成损失的，应当赔偿损失;因交通事故损坏城市绿化及设施的，交警部门在处理时应当及时通知城市绿化行政主管部门，造成的损失由事故责任人赔偿。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817e008c43017e33a48b3405d9 := inBand 100000 500000
theorem rule_ff8081817e008c43017e33a48b3405d9 (fen : Nat) :
    fine_ff8081817e008c43017e33a48b3405d9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817e008c43017e33a48b3405d9 99999, fine_ff8081817e008c43017e33a48b3405d9 100000, fine_ff8081817e008c43017e33a48b3405d9 500000, fine_ff8081817e008c43017e33a48b3405d9 500001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第四条　市、县（市、区）人民政府应当建立举报奖励制度。环保公益组织等单位和个人有权对大气环境违法行为进行举报，举报事项应当自受理之日起十五个工作日内办结，并将处理结果反馈举报人。对举报人的信息应当予以保密。查证属实的，应当予以奖励，奖励经费纳入财政保障。
鼓励公民采取绿色出行、节约能源等低碳生活方式，减少大气污染物排放。各级人民政府及有关部门应当加强大气污染防治宣传教育，推动公众参与。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff8081819ff54ab801a0b20346cc3de5 := remaining .workday 15
theorem rule_ff8081819ff54ab801a0b20346cc3de5 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0b20346cc3de5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54ab801a0b20346cc3de5 .workday 14, left_ff8081819ff54ab801a0b20346cc3de5 .workday 15, left_ff8081819ff54ab801a0b20346cc3de5 .workday 16, left_ff8081819ff54ab801a0b20346cc3de5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文
第十九条　违反本办法第十二条第三款的规定，经营者超出指定的地点从事经营活动的，由韶山风景名胜区管理机构责令停止违法行为，没收违法所得，并处三千元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款。经营者采取商业贿赂、欺诈等不正当手段获利，扰乱景区市场秩序的，由韶山风景名胜区管理机构责令改正，并处五千元以上一万元以下的罚款；情节严重的，处一万元以上两万元以下的罚款，责令停业整顿一个月至三个月。
罚款区间 · 「一万元以上两万元以下的罚款」
-/
def fine_ff8081817d283474017d3127c2f0184f := inBand 1000000 2000000
theorem rule_ff8081817d283474017d3127c2f0184f (fen : Nat) :
    fine_ff8081817d283474017d3127c2f0184f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081817d283474017d3127c2f0184f 999999, fine_ff8081817d283474017d3127c2f0184f 1000000, fine_ff8081817d283474017d3127c2f0184f 2000000, fine_ff8081817d283474017d3127c2f0184f 2000001) =
    (false, true, true, false) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第十一条　机动车驾驶人停放车辆应当遵守下列规定：
（一）遵守停车管理规定，有序停放在停车泊位；
（二）按照公示的收费标准交纳服务费用；
（三）不得损坏停车设施内的设施设备、标志标线；
（四）法律法规关于停车管理的其他规定。
违反前款第一项规定，在人行道、城市广场、公共停车场等公共区域停放机动车妨碍其他车辆、行人通行的，由城市管理部门指出违法行为，并予以口头警告，令其立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝驶离的，处二十元以上一百元以下罚款，并可将机动车依法拖移至不妨碍交通的地点或者指定场所。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def fine_ff80818191d62db00191ee70553962ad := inBand 2000 10000
theorem rule_ff80818191d62db00191ee70553962ad (fen : Nat) :
    fine_ff80818191d62db00191ee70553962ad fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (fine_ff80818191d62db00191ee70553962ad 1999, fine_ff80818191d62db00191ee70553962ad 2000, fine_ff80818191d62db00191ee70553962ad 10000, fine_ff80818191d62db00191ee70553962ad 10001) =
    (false, true, true, false) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第十二条　经批准的村庄规划，乡（镇）人民政府应当自批准之日起二十日内公布。
村庄规划总图、近期建设项目表和村庄规划管制规则等村庄规划基本成果由村民委员会保存并在村庄公共场所公布，供村民免费查阅咨询。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff80808176f4df370176f9cc95e90651 := remaining .day 20
theorem rule_ff80808176f4df370176f9cc95e90651 (used : Nat) :
    (∃ r : Int, left_ff80808176f4df370176f9cc95e90651 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808176f4df370176f9cc95e90651 .day 19, left_ff80808176f4df370176f9cc95e90651 .day 20, left_ff80808176f4df370176f9cc95e90651 .day 21, left_ff80808176f4df370176f9cc95e90651 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文
第三十七条　违反本条例第二十一条第一款规定，在禁止吸烟的场所吸烟的，由市人民政府确定的执法部门责令改正，可以处五十元罚款；拒不改正的，处二百元罚款。禁止吸烟的公共场所的经营者、管理者对吸烟行为未予以劝阻的，由市人民政府确定的执法部门处五百元以上二千元以下罚款。
违反本条例第二十一条第三款规定，经营者向未成年人售烟的，由烟草专卖主管部门责令改正，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_2c90e5b96c128b4c016cd64c33c91801 := inBand 20000 200000
theorem rule_2c90e5b96c128b4c016cd64c33c91801 (fen : Nat) :
    fine_2c90e5b96c128b4c016cd64c33c91801 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cd64c33c91801 19999, fine_2c90e5b96c128b4c016cd64c33c91801 20000, fine_2c90e5b96c128b4c016cd64c33c91801 200000, fine_2c90e5b96c128b4c016cd64c33c91801 200001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十一条　从事电梯安装、改造、修理、检验、检测、维护保养的单位应当在本市首次开展业务前向市特种设备安全监督管理部门报告单位名称、办公地点、联系方式、资质资格、持证人员等信息；上述信息发生变更的，应当自变更之日起三十日内向市特种设备安全监督管理部门报告。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081818d736ac1018de4a922191b72 := remaining .day 30
theorem rule_ff8081818d736ac1018de4a922191b72 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018de4a922191b72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736ac1018de4a922191b72 .day 29, left_ff8081818d736ac1018de4a922191b72 .day 30, left_ff8081818d736ac1018de4a922191b72 .day 31, left_ff8081818d736ac1018de4a922191b72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文
第三十一条　违反本条例第十三条规定，未经批准或者不按照批准的位置、界限、范围从事新建、改（重）建、扩建各类建设项目的，由县级以上水行政主管部门责令停止违法行为，补办审批手续；工程设施严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位或者个人承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，对个人可以处一万元以上五万元以下罚款，对单位可以处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181a1cf04ce01a1ed6a30817848 := inBand 1000000 5000000
theorem rule_ff808181a1cf04ce01a1ed6a30817848 (fen : Nat) :
    fine_ff808181a1cf04ce01a1ed6a30817848 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1ed6a30817848 999999, fine_ff808181a1cf04ce01a1ed6a30817848 1000000, fine_ff808181a1cf04ce01a1ed6a30817848 5000000, fine_ff808181a1cf04ce01a1ed6a30817848 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
