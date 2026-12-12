import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第三十八条　违反本条例第三十三条规定，以围湖造地或者围垦湿地洲滩等方式改变天然湖泊现状、影响湿地生态服务功能的，责令停止违法行为，限期恢复原状，处一万元以上五万元以下罚款，拒不恢复或者恢复不符合国家有关规定的，有关部门可以指定有能力的单位代为恢复，所需费用由当事人承担；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5b96927fe92016928cb55c4011c := inBand 1000000 5000000
theorem rule_2c90e5b96927fe92016928cb55c4011c (fen : Nat) :
    fine_2c90e5b96927fe92016928cb55c4011c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b96927fe92016928cb55c4011c 999999, fine_2c90e5b96927fe92016928cb55c4011c 1000000, fine_2c90e5b96927fe92016928cb55c4011c 5000000, fine_2c90e5b96927fe92016928cb55c4011c 5000001) =
    (false, true, true, false) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第三十五条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起十日内由常务委员会报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起十日内」
-/
def left_ff808181927f0931019449045ae90af2 := remaining .day 10
theorem rule_ff808181927f0931019449045ae90af2 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019449045ae90af2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0931019449045ae90af2 .day 9, left_ff808181927f0931019449045ae90af2 .day 10, left_ff808181927f0931019449045ae90af2 .day 11, left_ff808181927f0931019449045ae90af2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文
第六条　物业服务人除遵守法律、法规的规定外，还应当履行下列义务：
（一）自物业服务合同签订之日起三十日内，进驻服务前，物业服务合同在住宅物业管理区域显著位置公示，并报县（市、区）住房和城乡建设部门、街道办事处或者乡镇人民政府备案；
（二）物业使用应当依法进行承接查验。查验结果在住宅物业管理区域显著位置公示，并报县（市、区）住房和城乡建设部门、街道办事处或者乡镇人民政府备案；
（三）每年三月底前，上年度物业服务合同履行、物业专项维修资金使用情况以及接受委托利用业主共用部位和共用设施设备进行经营的收支情况在住宅物业管理区域显著位置公示，并报街道办事处或者乡镇人民政府备案；
（四）物业服务合同终止的，自合同终止之日起十五日内或者按照约定期限退出住宅物业管理区域，并按规定退还有关预收费用和公共收益，移交有关财物、管理资料；
（五）在住宅物业管理区域内执行政府依法实施的各项管理措施，积极配合开展社区建设、社会治安综合治理相关工作。
期限余量 · 「自合同终止之日起十五日内」
-/
def left_ff808181927f0e7b0196a4871a6d3b1f := remaining .day 15
theorem rule_ff808181927f0e7b0196a4871a6d3b1f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196a4871a6d3b1f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0196a4871a6d3b1f .day 14, left_ff808181927f0e7b0196a4871a6d3b1f .day 15, left_ff808181927f0e7b0196a4871a6d3b1f .day 16, left_ff808181927f0e7b0196a4871a6d3b1f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第八条　编制村庄规划应当听取基层组织和村民意见，加强与相关部门衔接，坚持简便实用、符合实际。
村庄规划报送自然资源和规划部门审查、县（市、区）人民政府批准前，应当经三分之二以上村民代表或者村民会议三分之二以上成员同意。经批准的村庄规划应当自批准之日起二十日内由村民委员会进行公告。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff8081819a7c996b019a963bec9e52cb := remaining .day 20
theorem rule_ff8081819a7c996b019a963bec9e52cb (used : Nat) :
    (∃ r : Int, left_ff8081819a7c996b019a963bec9e52cb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819a7c996b019a963bec9e52cb .day 19, left_ff8081819a7c996b019a963bec9e52cb .day 20, left_ff8081819a7c996b019a963bec9e52cb .day 21, left_ff8081819a7c996b019a963bec9e52cb .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文
第十一条　山体水体保护规划按以下程序编制、审批和备案：
（一）市自然资源和规划部门组织编制山体水体保护规划时，应当征求相关行政主管部门及各级人民政府（含街道办事处）、村民委员会、居民委员会的意见，采取论证会、听证会等方式广泛征求专家和公众意见，并将草案向社会公示，公示的时间不得少于三十日；
（二）市人民政府应当依法批准山体水体保护规划，并向社会公布；
（三）市人民政府应当将批准的山体水体保护规划自公布之日起三十日内报市人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819ff541ea01a0a4587a2e6ddd := remaining .day 30
theorem rule_ff8081819ff541ea01a0a4587a2e6ddd (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0a4587a2e6ddd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff541ea01a0a4587a2e6ddd .day 29, left_ff8081819ff541ea01a0a4587a2e6ddd .day 30, left_ff8081819ff541ea01a0a4587a2e6ddd .day 31, left_ff8081819ff541ea01a0a4587a2e6ddd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第三十二条　违反本条例第二十六条第二款、第三款规定，未落实矿山开采扬尘污染防治要求的，由生态环境主管部门责令改正，并处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819a7c996b019a963bec8552c8 := inBand 1000000 10000000
theorem rule_ff8081819a7c996b019a963bec8552c8 (fen : Nat) :
    fine_ff8081819a7c996b019a963bec8552c8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819a7c996b019a963bec8552c8 999999, fine_ff8081819a7c996b019a963bec8552c8 1000000, fine_ff8081819a7c996b019a963bec8552c8 10000000, fine_ff8081819a7c996b019a963bec8552c8 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第三十四条　违反本条例第十四条规定，在户外使用音响器材造成噪声污染的，由城市管理综合执法部门责令改正，拒不改正的，处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819a7c97b2019a963becf24ace := inBand 20000 50000
theorem rule_ff8081819a7c97b2019a963becf24ace (fen : Nat) :
    fine_ff8081819a7c97b2019a963becf24ace fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819a7c97b2019a963becf24ace 19999, fine_ff8081819a7c97b2019a963becf24ace 20000, fine_ff8081819a7c97b2019a963becf24ace 50000, fine_ff8081819a7c97b2019a963becf24ace 50001) =
    (false, true, true, false) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文
第三十六条　违反本条例第十七条规定，擅自设置、撤除停车泊位的，由城市管理主管部门和公安机关交通管理部门,依照各自管理权限，责令停止违法行为，限期恢复原状，并处以每车位五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081817d283474017d31014da21790 := inBand 50000 100000
theorem rule_ff8081817d283474017d31014da21790 (fen : Nat) :
    fine_ff8081817d283474017d31014da21790 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081817d283474017d31014da21790 49999, fine_ff8081817d283474017d31014da21790 50000, fine_ff8081817d283474017d31014da21790 100000, fine_ff8081817d283474017d31014da21790 100001) =
    (false, true, true, false) := by decide

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文
第十四条　违反本条例第十三条第二款规定的，由农业农村部门责令限期改正；逾期不改正的，对个人处以一千元以上五千元以下罚款，对单位处以五千元以上二万元以下罚款。
违反本条例第十三条第四款规定的，由农业农村部门责令停止违法行为，违法所得二万元及以上的，处以违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足二万元的，处以一万元以上二万元以下罚款。
对违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff8081819b697249019b87d719a26b7c := inBand 1000000 2000000
theorem rule_ff8081819b697249019b87d719a26b7c (fen : Nat) :
    fine_ff8081819b697249019b87d719a26b7c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081819b697249019b87d719a26b7c 999999, fine_ff8081819b697249019b87d719a26b7c 1000000, fine_ff8081819b697249019b87d719a26b7c 2000000, fine_ff8081819b697249019b87d719a26b7c 2000001) =
    (false, true, true, false) := by decide

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文
第十九条　违反本条例第十条第二项规定，围拦库湾、分割水面的，责令停止违法行为、采取补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b6b8423018b84e338d95652 := inBand 1000000 5000000
theorem rule_ff8081818b6b8423018b84e338d95652 (fen : Nat) :
    fine_ff8081818b6b8423018b84e338d95652 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b6b8423018b84e338d95652 999999, fine_ff8081818b6b8423018b84e338d95652 1000000, fine_ff8081818b6b8423018b84e338d95652 5000000, fine_ff8081818b6b8423018b84e338d95652 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
