import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第二十一条　单位或者个人违反本条例第七条第三项规定，在责任区域从事洗车、生产、加工等经营活动的，责令改正，并由城市管理部门对个人或者单位处以200元以上2000元以下罚款。
罚款区间 · 「200元以上2000元以下罚款」
-/
def fine_ff8080816fbc57c101709e3dff392da5 := inBand 20000 200000
theorem rule_ff8080816fbc57c101709e3dff392da5 (fen : Nat) :
    fine_ff8080816fbc57c101709e3dff392da5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8080816fbc57c101709e3dff392da5 19999, fine_ff8080816fbc57c101709e3dff392da5 20000, fine_ff8080816fbc57c101709e3dff392da5 200000, fine_ff8080816fbc57c101709e3dff392da5 200001) =
    (false, true, true, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第六十一条　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，城乡规划主管部门应当自逾期之日起十日内向建设工程所在地县级以上地方人民政府书面报告，县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
期限余量 · 「自逾期之日起十日内」
-/
def left_2c90e5b9681cdbbd0168400f23f30a3e := remaining .day 10
theorem rule_2c90e5b9681cdbbd0168400f23f30a3e (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd0168400f23f30a3e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b9681cdbbd0168400f23f30a3e .day 9, left_2c90e5b9681cdbbd0168400f23f30a3e .day 10, left_2c90e5b9681cdbbd0168400f23f30a3e .day 11, left_2c90e5b9681cdbbd0168400f23f30a3e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第四十九条　城市管理主管部门应当将权力清单、执法依据、执法程序、处罚标准等信息向社会公开，并公布投诉举报电话和线上举报等监督方式，主动接受社会监督。
任何单位和个人都有权对违反城市管理法律法规的行为进行投诉、举报，对城市管理工作提出意见、建议。
接到投诉、举报的部门，应当自收到投诉、举报之日起五个工作日内，予以处理并告知投诉人、举报人；投诉、举报事项不属于其职责的，应当及时移送有关部门处理。
有关部门应当对投诉人、举报人的信息予以保密。
期限余量 · 「自收到投诉、举报之日起五个工作日内」
-/
def left_ff808181971b83ab01979a94b24a66d8 := remaining .workday 5
theorem rule_ff808181971b83ab01979a94b24a66d8 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01979a94b24a66d8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181971b83ab01979a94b24a66d8 .workday 4, left_ff808181971b83ab01979a94b24a66d8 .workday 5, left_ff808181971b83ab01979a94b24a66d8 .workday 6, left_ff808181971b83ab01979a94b24a66d8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文
第十七条　污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。竣工验收合格的，方可交付使用，并自竣工验收合格之日起15日内，将竣工验收报告及相关资料报城市管理部门备案。对验收不合格的污水处理设施，建设单位应当组织返修或者重建，并负责返修或者重建期间的维护管理。
期限余量 · 「自竣工验收合格之日起15日内」
-/
def left_ff808081713927d10171a6829a810b5a := remaining .day 15
theorem rule_ff808081713927d10171a6829a810b5a (used : Nat) :
    (∃ r : Int, left_ff808081713927d10171a6829a810b5a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081713927d10171a6829a810b5a .day 14, left_ff808081713927d10171a6829a810b5a .day 15, left_ff808081713927d10171a6829a810b5a .day 16, left_ff808081713927d10171a6829a810b5a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第三十七条　违反本条例规定，擅自拆除或者损坏采砂现场监控设备的，由市、县（区）人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b0193c8b6678a1f78 := inBand 1000000 3000000
theorem rule_ff808181927f0e7b0193c8b6678a1f78 (fen : Nat) :
    fine_ff808181927f0e7b0193c8b6678a1f78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b0193c8b6678a1f78 999999, fine_ff808181927f0e7b0193c8b6678a1f78 1000000, fine_ff808181927f0e7b0193c8b6678a1f78 3000000, fine_ff808181927f0e7b0193c8b6678a1f78 3000001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第二十一条　公安机关应当自收到养犬人的申请材料之日起5个工作日内对申请材料进行审核。符合登记条件的，应当核发养犬登记证和犬只标识牌。不符合登记条件的，不予登记并说明理由。
经登记核发犬只标识牌的，应当随时佩戴。
期限余量 · 「自收到养犬人的申请材料之日起5个工作日内」
-/
def left_ff808081713927d10171a679092d0b31 := remaining .workday 5
theorem rule_ff808081713927d10171a679092d0b31 (used : Nat) :
    (∃ r : Int, left_ff808081713927d10171a679092d0b31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081713927d10171a679092d0b31 .workday 4, left_ff808081713927d10171a679092d0b31 .workday 5, left_ff808081713927d10171a679092d0b31 .workday 6, left_ff808081713927d10171a679092d0b31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第十条　文化主管部门和有关部门进行非物质文化遗产调查，应当对非物质文化遗产予以认定，运用文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、系统和全面记录，建立非物质文化遗产档案及相关数据库。除依法应当保密的外，非物质文化遗产档案以及相关数据信息应当公开，便于公众查阅。
文化主管部门和其他有关部门进行非物质文化遗产调查，应当收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料，并妥善保存，防止损毁、流失。其他有关部门取得的实物图片、资料复制件，应当在调查结束后三十日内汇交同级文化主管部门。
期限余量 · 「三十日内」
-/
def left_ff808081774c7a3d017765b781060f2e := remaining .day 30
theorem rule_ff808081774c7a3d017765b781060f2e (used : Nat) :
    (∃ r : Int, left_ff808081774c7a3d017765b781060f2e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081774c7a3d017765b781060f2e .day 29, left_ff808081774c7a3d017765b781060f2e .day 30, left_ff808081774c7a3d017765b781060f2e .day 31, left_ff808081774c7a3d017765b781060f2e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
