import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第三十五条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向所在地供热行政主管部门提出申请。供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当收回供热许可证，并对供热范围内的用户用热作出妥善安排；不准予停业或者歇业的，应当书面说明理由。
供热单位转让供热设施经营权的，应当向供热行政主管部门提出申请，经批准后，方可办理转让手续；受让方应当具备供热经营许可管理有关规定的条件；转让方与受让方应当就热源、管网、档案资料移交等内容签订转让协议，并向供热行政主管部门备案。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80818179b2b3250179c54c47340870 := remaining .day 20
theorem rule_ff80818179b2b3250179c54c47340870 (used : Nat) :
    (∃ r : Int, left_ff80818179b2b3250179c54c47340870 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818179b2b3250179c54c47340870 .day 19, left_ff80818179b2b3250179c54c47340870 .day 20, left_ff80818179b2b3250179c54c47340870 .day 21, left_ff80818179b2b3250179c54c47340870 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文
第四十条　违反本条例第二十四条第六项规定，毁坏居民小区内公共绿地，擅自种植农作物的，由环境卫生主管部门责令停止违法行为、限期恢复原状，可以处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a0d860d3f9124b := inBand 200000 500000
theorem rule_ff8081819ff54a6401a0d860d3f9124b (fen : Nat) :
    fine_ff8081819ff54a6401a0d860d3f9124b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a0d860d3f9124b 199999, fine_ff8081819ff54a6401a0d860d3f9124b 200000, fine_ff8081819ff54a6401a0d860d3f9124b 500000, fine_ff8081819ff54a6401a0d860d3f9124b 500001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文
第二十一条　经营性停车设施的经营者应当依法办理营业执照、税务登记等相关手续，并在停车设施投入使用之日起十个工作日内，持下列资料向市、县（市）人民政府公安机关交通管理部门备案：
（一）经营者和停车设施基本信息；
（二）土地权属证明；
（三）停车设施平面示意图、方位图；
（四）中标通知书或委托经营协议；
（五）停车设施管理制度；
（六）停车设施设备清单。
非经营性停车场的管理者，应当在停车场投入使用之日起十个工作日内向市、县（市）人民政府公安机关交通管理部门备案，报送管理者基本信息、停车场基本信息、停车场平面示意图、方位图和设备清单。
机械式立体停车设施的经营者或者管理者除提供本条第一款或者第二款规定的材料外，还应当提供特种设备使用登记证书。
备案事项发生变更的，经营者或者管理者应当自变更之日起十个工作日内，向原备案机关变更备案。经营性停车设施和非经营性停车场停止使用、改变用途的，经营者或者管理者应当提前十个工作日告知原备案机关，并同时向社会公告。
本条例施行前已经投入使用的经营性停车设施的经营者和非经营性停车场的管理者，应当在本条例施行之日起三十日内办理备案。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff8081819150415e0191a7b7c9ba0cc0 := remaining .workday 10
theorem rule_ff8081819150415e0191a7b7c9ba0cc0 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e0191a7b7c9ba0cc0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819150415e0191a7b7c9ba0cc0 .workday 9, left_ff8081819150415e0191a7b7c9ba0cc0 .workday 10, left_ff8081819150415e0191a7b7c9ba0cc0 .workday 11, left_ff8081819150415e0191a7b7c9ba0cc0 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第二十九条　违反本条例第十四条第一款、第二款规定，公墓新建墓穴超过规定面积的，由民政部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款；新建墓碑超过规定高度的，处每一墓碑一千元罚款。
公墓新建墓区未按照规定比例配建节地生态安葬墓位的，公益性公墓未按照规定配建免费安葬区的，由民政部门责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161282b8f406e8a := inBand 1000000 3000000
theorem rule_4028abcc612777930161282b8f406e8a (fen : Nat) :
    fine_4028abcc612777930161282b8f406e8a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161282b8f406e8a 999999, fine_4028abcc612777930161282b8f406e8a 1000000, fine_4028abcc612777930161282b8f406e8a 3000000, fine_4028abcc612777930161282b8f406e8a 3000001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文
第三十三条　违反本条例第三十条第二款规定，市、县（市）区政府及其渔业行政主管部门启动预防自然灾害预案后，海洋渔业船舶拒不执行渔业行政主管部门作出的禁止离港、停航、改航、停止作业、返港指令的，由渔业行政主管部门责令改正，对船长或者直接责任人处一千元以上一万元以下罚款；情节严重的，暂扣船长职务证书三至六个月；情节特别严重的，吊销船长职务证书。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818188c8b06b018944be21ce1370 := inBand 100000 1000000
theorem rule_ff80818188c8b06b018944be21ce1370 (fen : Nat) :
    fine_ff80818188c8b06b018944be21ce1370 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818188c8b06b018944be21ce1370 99999, fine_ff80818188c8b06b018944be21ce1370 100000, fine_ff80818188c8b06b018944be21ce1370 1000000, fine_ff80818188c8b06b018944be21ce1370 1000001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第十七条　已注册登记的电动自行车所有权发生转移的，当事人应当自车辆交付之日起三十日内，向原登记机关申请转移登记，交验车辆，并提交下列材料：
（一）车辆原所有人和现所有人的身份证明；
（二）车辆的号牌、行驶证；
（三）车辆所有权转移的有关证明、凭证。
期限余量 · 「自车辆交付之日起三十日内」
-/
def left_ff80818181669d2401816b0b79611e3a := remaining .day 30
theorem rule_ff80818181669d2401816b0b79611e3a (used : Nat) :
    (∃ r : Int, left_ff80818181669d2401816b0b79611e3a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181669d2401816b0b79611e3a .day 29, left_ff80818181669d2401816b0b79611e3a .day 30, left_ff80818181669d2401816b0b79611e3a .day 31, left_ff80818181669d2401816b0b79611e3a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文
第三十四条　违反本条例第二十六条规定，未按照法律、法规和国家、省的有关规定，对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物进行无害化处理的，由农业农村主管部门责令无害化处理，所需费用由违法行为人承担，可以处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a0d860d3cd7ff7 := inBand 100000 300000
theorem rule_ff808181a0bc9b0a01a0d860d3cd7ff7 (fen : Nat) :
    fine_ff808181a0bc9b0a01a0d860d3cd7ff7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a0d860d3cd7ff7 99999, fine_ff808181a0bc9b0a01a0d860d3cd7ff7 100000, fine_ff808181a0bc9b0a01a0d860d3cd7ff7 300000, fine_ff808181a0bc9b0a01a0d860d3cd7ff7 300001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文
第十一条　违反本条例规定，在饮用水水源一级保护区内从事畜禽养殖、网箱养殖、投饵式养殖、餐饮经营、洗车经营活动的，组织进行旅游、露营、野炊、游泳、垂钓、水上训练、放生、清洗车辆或者容器等可能污染饮用水水体活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内旅游、露营、野炊、游泳、垂钓、水上训练、放生、清洗车辆或者容器等可能污染饮用水水体的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a0d860d3e37ffb := inBand 2000000 10000000
theorem rule_ff808181a0bc9b0a01a0d860d3e37ffb (fen : Nat) :
    fine_ff808181a0bc9b0a01a0d860d3e37ffb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a0d860d3e37ffb 1999999, fine_ff808181a0bc9b0a01a0d860d3e37ffb 2000000, fine_ff808181a0bc9b0a01a0d860d3e37ffb 10000000, fine_ff808181a0bc9b0a01a0d860d3e37ffb 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
