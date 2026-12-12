import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文
第十五条　养犬证、智能犬牌丢失或者损毁的，养犬人应当自丢失或者损毁之日起十五日内，到养犬登记办理点申请补发，补发费用由养犬人承担。
期限余量 · 「自丢失或者损毁之日起十五日内」
-/
def left_ff8081818a1cb546018a2bc8b7623ae9 := remaining .day 15
theorem rule_ff8081818a1cb546018a2bc8b7623ae9 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2bc8b7623ae9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb546018a2bc8b7623ae9 .day 14, left_ff8081818a1cb546018a2bc8b7623ae9 .day 15, left_ff8081818a1cb546018a2bc8b7623ae9 .day 16, left_ff8081818a1cb546018a2bc8b7623ae9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第十八条　申请从事热经营的企业，应当向城市供热主管部门提出申请，城市供热主管部门应当自收到申请材料之日起十五日内审核完毕。对符合条件的，依法核发《供热经营许可证》；不符合条件的，书面告知申请人并说明理由。未取得城市供热主管部门核发的《供热经营许可证》的，不得从事供热经营活动。
《供热经营许可证》有效期为三年，已经取得《供热经营许可证》的热经营企业，需要继续供热经营的，应当在《供热经营许可证》有效期届满三十日前，重新申请《供热经营许可证》。
热经营企业应当按照供热经营许可确定的供热区域和供热方式提供供热服务。
热经营企业不得擅自变更供热区域、供热方式。
期限余量 · 「自收到申请材料之日起十五日内」
-/
def left_ff808181927f12760192adafbdc504b3 := remaining .day 15
theorem rule_ff808181927f12760192adafbdc504b3 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192adafbdc504b3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760192adafbdc504b3 .day 14, left_ff808181927f12760192adafbdc504b3 .day 15, left_ff808181927f12760192adafbdc504b3 .day 16, left_ff808181927f12760192adafbdc504b3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文
第三十条　违反本条例第二十三条规定，在公园和广场内组织或者开展娱乐、健身等活动，未遵守有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量的，由公安部门说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a013adfc95181c := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a013adfc95181c (fen : Nat) :
    fine_ff8081819ff54a6401a013adfc95181c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a013adfc95181c 199999, fine_ff8081819ff54a6401a013adfc95181c 200000, fine_ff8081819ff54a6401a013adfc95181c 2000000, fine_ff8081819ff54a6401a013adfc95181c 2000001) =
    (false, true, true, false) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文
第三十三条　违反本条例第二十条规定，由城市市容和环境卫生行政主管部门责令限期改正;逾期不改正的,处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817e9b236f017e9e9a64860c2b := inBand 5000 20000
theorem rule_ff8081817e9b236f017e9e9a64860c2b (fen : Nat) :
    fine_ff8081817e9b236f017e9e9a64860c2b fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817e9b236f017e9e9a64860c2b 4999, fine_ff8081817e9b236f017e9e9a64860c2b 5000, fine_ff8081817e9b236f017e9e9a64860c2b 20000, fine_ff8081817e9b236f017e9e9a64860c2b 20001) =
    (false, true, true, false) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十三条　违反本条例第二十二条规定，损伤古树名木的，处以五千元以下的罚款；砍伐古树名木的，处以一万元以上三万元以下罚款，并依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808172b5f24f0172dfc7e25314eb := inBand 1000000 3000000
theorem rule_ff80808172b5f24f0172dfc7e25314eb (fen : Nat) :
    fine_ff80808172b5f24f0172dfc7e25314eb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808172b5f24f0172dfc7e25314eb 999999, fine_ff80808172b5f24f0172dfc7e25314eb 1000000, fine_ff80808172b5f24f0172dfc7e25314eb 3000000, fine_ff80808172b5f24f0172dfc7e25314eb 3000001) =
    (false, true, true, false) := by decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文
第二十七条　违反本条例第十二条规定，机动车排放检验机构篡改、伪造监测数据或出具虚假监测报告的，由生态环境主管部门没收违法所得并处十万元以上五十万元以下的罚款；情节严重的，由负责资质认定的部门依法依规撤销其资质认定证书。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff80818181951ad50181b35ce3ba45be := inBand 10000000 50000000
theorem rule_ff80818181951ad50181b35ce3ba45be (fen : Nat) :
    fine_ff80818181951ad50181b35ce3ba45be fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80818181951ad50181b35ce3ba45be 9999999, fine_ff80818181951ad50181b35ce3ba45be 10000000, fine_ff80818181951ad50181b35ce3ba45be 50000000, fine_ff80818181951ad50181b35ce3ba45be 50000001) =
    (false, true, true, false) := by decide

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文
第三十条　违反本条例规定有下列行为之一的，按照下列规定予以处罚：
（一）开展广场舞等露天文体活动，违反关于社会生活噪声污染防治的规定，制造噪声干扰他人正常生活，构成违反治安管理行为的，由公安机关处以警告；警告后不改正的，处以二百元以上五百元以下罚款。
（二）在树木、建筑物、构筑物、市政设施或者地面上乱喷涂、乱刻画、乱张贴的，由城市管理行政执法部门责令清除，并处五十元以上二百元以下罚款。
（三）随地吐痰、便溺的，由城市管理行政执法部门处以一百元罚款；乱扔果皮、纸屑、烟蒂、饮料罐、包装物、口香糖、一次性餐具等废弃物的，责令自行清除；拒不清除的，处以二十元以上一百元以下罚款。
（四）饲养人未及时清除宠物在公共场所的排泄物的，由城市管理行政执法部门责令清除；拒不清除的，处以一百元罚款。
其他不文明行为，法律、法规已有处罚规定的，从其规定。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def fine_ff8081817e5815dc017e7b77feb34a3f := inBand 2000 10000
theorem rule_ff8081817e5815dc017e7b77feb34a3f (fen : Nat) :
    fine_ff8081817e5815dc017e7b77feb34a3f fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (fine_ff8081817e5815dc017e7b77feb34a3f 1999, fine_ff8081817e5815dc017e7b77feb34a3f 2000, fine_ff8081817e5815dc017e7b77feb34a3f 10000, fine_ff8081817e5815dc017e7b77feb34a3f 10001) =
    (false, true, true, false) := by decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文
第四十二条　违反本条例第二十二条规定，农村饮用水安全工程设施建成后，未经水质检测合格即开始供水的，由县级以上卫生健康行政主管部门责令限期改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818181a9352f0181b359638b11a3 := inBand 1000000 3000000
theorem rule_ff80818181a9352f0181b359638b11a3 (fen : Nat) :
    fine_ff80818181a9352f0181b359638b11a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818181a9352f0181b359638b11a3 999999, fine_ff80818181a9352f0181b359638b11a3 1000000, fine_ff80818181a9352f0181b359638b11a3 3000000, fine_ff80818181a9352f0181b359638b11a3 3000001) =
    (false, true, true, false) := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文
第三十一条　违反本条例第十五条规定，擅自关闭、闲置或者拆除生活垃圾分类处理设施、场所的，由市、县（市、区）人民政府城市管理主管部门责令改正，并对单位处十万元以上一百万元以下罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff80818198a7eafa0198f06e1df55f40 := inBand 10000000 100000000
theorem rule_ff80818198a7eafa0198f06e1df55f40 (fen : Nat) :
    fine_ff80818198a7eafa0198f06e1df55f40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80818198a7eafa0198f06e1df55f40 9999999, fine_ff80818198a7eafa0198f06e1df55f40 10000000, fine_ff80818198a7eafa0198f06e1df55f40 100000000, fine_ff80818198a7eafa0198f06e1df55f40 100000001) =
    (false, true, true, false) := by decide

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文
第十二条　对违反本条例第六条、第七条、第八条规定的，情节轻微的由网信部门对主要负责人实施约谈，责令整改；拒不改正或情节严重的，协调有关部门和平台实施限制从事网络信息服务、网上行为限制、行业禁入、暂停信息更新等惩戒措施，处二万元以上三万元以下罚款。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def fine_ff8081818a1cb546018a2bd756383c0c := inBand 2000000 3000000
theorem rule_ff8081818a1cb546018a2bd756383c0c (fen : Nat) :
    fine_ff8081818a1cb546018a2bd756383c0c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (fine_ff8081818a1cb546018a2bd756383c0c 1999999, fine_ff8081818a1cb546018a2bd756383c0c 2000000, fine_ff8081818a1cb546018a2bd756383c0c 3000000, fine_ff8081818a1cb546018a2bd756383c0c 3000001) =
    (false, true, true, false) := by decide

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文
第四十二条　占用、损毁、涂改或者擅自移动饮用水水源保护区的地理界标、警示标志和隔离防护设施的，由饮用水水源保护区所在地的环境保护行政主管部门责令恢复原状；逾期不恢复的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5b965c6ae130166d21e60ab1037 := inBand 100000 500000
theorem rule_2c90e5b965c6ae130166d21e60ab1037 (fen : Nat) :
    fine_2c90e5b965c6ae130166d21e60ab1037 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5b965c6ae130166d21e60ab1037 99999, fine_2c90e5b965c6ae130166d21e60ab1037 100000, fine_2c90e5b965c6ae130166d21e60ab1037 500000, fine_2c90e5b965c6ae130166d21e60ab1037 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
