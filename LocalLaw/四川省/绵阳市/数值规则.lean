import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文
第十三条　单位和个人饲养犬只，应当按照规定定期免疫接种狂犬病疫苗。
养犬人应当自犬只出生满三个月之日起十五日内，为犬只接种狂犬病疫苗并在免疫有效期届满前对犬只再次进行免疫。
狂犬病疫苗接种机构或者组织实施单位，应当为养犬人出具犬只免疫证明。
期限余量 · 「自犬只出生满三个月之日起十五日内」
-/
def left_ff8081818345d25801835a0e4e2b3c80 := remaining .day 15
theorem rule_ff8081818345d25801835a0e4e2b3c80 (used : Nat) :
    (∃ r : Int, left_ff8081818345d25801835a0e4e2b3c80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818345d25801835a0e4e2b3c80 .day 14, left_ff8081818345d25801835a0e4e2b3c80 .day 15, left_ff8081818345d25801835a0e4e2b3c80 .day 16, left_ff8081818345d25801835a0e4e2b3c80 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文
第五十一条　非规模化畜禽养殖者违反本条例第三十七条第一项规定，造成环境污染的，由生态环境主管部门责令限期改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a04268aaea535b := inBand 50000 500000
theorem rule_ff8081819ff54ab801a04268aaea535b (fen : Nat) :
    fine_ff8081819ff54ab801a04268aaea535b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a04268aaea535b 49999, fine_ff8081819ff54ab801a04268aaea535b 50000, fine_ff8081819ff54ab801a04268aaea535b 500000, fine_ff8081819ff54ab801a04268aaea535b 500001) =
    (false, true, true, false) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文
第四十三条　违反本条例第十六条第二款规定，擅自设置、移动、涂改或者损毁历史建筑、历史文化街区标志牌的，由市、县（市）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081713927d10171b57ca45e1502 := inBand 1000000 5000000
theorem rule_ff808081713927d10171b57ca45e1502 (fen : Nat) :
    fine_ff808081713927d10171b57ca45e1502 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081713927d10171b57ca45e1502 999999, fine_ff808081713927d10171b57ca45e1502 1000000, fine_ff808081713927d10171b57ca45e1502 5000000, fine_ff808081713927d10171b57ca45e1502 5000001) =
    (false, true, true, false) := by decide

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文
第三十一条　违反本条例第十八条规定，对历史文化遗址实施原址保护未确定保护措施或者保护措施未报市人民政府文物主管部门批准的，由市人民政府文物主管部门责令改正；逾期不改正的，对建设单位处五千元以上两万元以下的罚款；对历史文化遗址造成损坏的，处两万元以上十万元以下的罚款。
罚款区间 · 「两万元以上十万元以下的罚款」
-/
def fine_ff8081819014ec3f01904338f99249c2 := inBand 2000000 10000000
theorem rule_ff8081819014ec3f01904338f99249c2 (fen : Nat) :
    fine_ff8081819014ec3f01904338f99249c2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819014ec3f01904338f99249c2 1999999, fine_ff8081819014ec3f01904338f99249c2 2000000, fine_ff8081819014ec3f01904338f99249c2 10000000, fine_ff8081819014ec3f01904338f99249c2 10000001) =
    (false, true, true, false) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文
第三十六条　违反本条例第二十四条第一款第一项、第二项规定，机动车停车设施的经营者未制定并落实车辆停放、环境卫生、配套设施和路面或者地面维护保养等制度的，或者未在停车设施出入口的显著位置公示停车设施标志、服务项目、车位数量、应急情况处置流程等事项的，由城市管理执法部门责令限期改正；逾期未改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff80818188d322d501890b8ce6a15e93 := inBand 100000 500000
theorem rule_ff80818188d322d501890b8ce6a15e93 (fen : Nat) :
    fine_ff80818188d322d501890b8ce6a15e93 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818188d322d501890b8ce6a15e93 99999, fine_ff80818188d322d501890b8ce6a15e93 100000, fine_ff80818188d322d501890b8ce6a15e93 500000, fine_ff80818188d322d501890b8ce6a15e93 500001) =
    (false, true, true, false) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文
第四十五条　饲养宠物应当符合相关规定，不得影响环境卫生。宠物饲养人对宠物在城市道路和公共场所产生的排泄物应当立即自行清除。
违反前款规定的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff541ea01a042677baa5fc2 := inBand 5000 20000
theorem rule_ff8081819ff541ea01a042677baa5fc2 (fen : Nat) :
    fine_ff8081819ff541ea01a042677baa5fc2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a042677baa5fc2 4999, fine_ff8081819ff541ea01a042677baa5fc2 5000, fine_ff8081819ff541ea01a042677baa5fc2 20000, fine_ff8081819ff541ea01a042677baa5fc2 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文
第四十五条　机动车不按照城市道路停车泊位的标识方向停放的，公安机关交通管理部门可以指出违法行为，并予以口头警告，责令改正；机动车驾驶人不在现场或者虽在现场但拒绝改正的，处二十元以上两百元以下的罚款。
罚款区间 · 「二十元以上两百元以下的罚款」
-/
def fine_ff8081819ff541ea01a042688c085fdc := inBand 2000 20000
theorem rule_ff8081819ff541ea01a042688c085fdc (fen : Nat) :
    fine_ff8081819ff541ea01a042688c085fdc fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a042688c085fdc 1999, fine_ff8081819ff541ea01a042688c085fdc 2000, fine_ff8081819ff541ea01a042688c085fdc 20000, fine_ff8081819ff541ea01a042688c085fdc 20001) =
    (false, true, true, false) := by decide

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文
第四十八条　水电站运营单位违反本条例第三十五条第二款规定，未及时清除大坝（水闸）管理范围内的水面漂浮物和有害水生植物的，由市、县（市、区）人民政府水行政主管部门责令限期改正，逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0426823a1534b := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a0426823a1534b (fen : Nat) :
    fine_ff8081819ff54ab801a0426823a1534b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0426823a1534b 499999, fine_ff8081819ff54ab801a0426823a1534b 500000, fine_ff8081819ff54ab801a0426823a1534b 2000000, fine_ff8081819ff54ab801a0426823a1534b 2000001) =
    (false, true, true, false) := by decide

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文
第三十条　违反本条例第二十三条第二款规定，损坏或者擅自移动、涂改、遮挡海绵城市设施警示标识标牌的，由城市管理执法部门责令限期改正，拒不改正的，可以处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818191d60d410191deea75141ff3 := inBand 20000 50000
theorem rule_ff80818191d60d410191deea75141ff3 (fen : Nat) :
    fine_ff80818191d60d410191deea75141ff3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818191d60d410191deea75141ff3 19999, fine_ff80818191d60d410191deea75141ff3 20000, fine_ff80818191d60d410191deea75141ff3 50000, fine_ff80818191d60d410191deea75141ff3 50001) =
    (false, true, true, false) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文
第二十条　物业服务期限届满前，业主依法共同决定续聘原物业服务人的，应当与原物业服务人在合同期限届满前续订物业服务合同。物业服务人不同意续聘的，应当在合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期，当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
业主、业主委员会应当与选聘的物业服务人签订书面物业服务合同。物业服务人应当自签订物业服务合同之日起三十日内，将物业服务合同抄报街道办事处（乡镇人民政府）和县（市、区）人民政府住房城乡建设主管部门。
期限余量 · 「自签订物业服务合同之日起三十日内」
-/
def left_ff8081818793dad60187bc7c61cb0c79 := remaining .day 30
theorem rule_ff8081818793dad60187bc7c61cb0c79 (used : Nat) :
    (∃ r : Int, left_ff8081818793dad60187bc7c61cb0c79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818793dad60187bc7c61cb0c79 .day 29, left_ff8081818793dad60187bc7c61cb0c79 .day 30, left_ff8081818793dad60187bc7c61cb0c79 .day 31, left_ff8081818793dad60187bc7c61cb0c79 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
