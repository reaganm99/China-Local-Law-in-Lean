import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第二十七条　违反本规定第二十四条规定，互联网租赁自行车经营者未及时清理违规停放的自行车，造成乱摆放问题严重影响市容的，由城市管理主管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818364d903018407e7517874c5 := inBand 1000000 5000000
theorem rule_ff8081818364d903018407e7517874c5 (fen : Nat) :
    fine_ff8081818364d903018407e7517874c5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818364d903018407e7517874c5 999999, fine_ff8081818364d903018407e7517874c5 1000000, fine_ff8081818364d903018407e7517874c5 5000000, fine_ff8081818364d903018407e7517874c5 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文
第六条　任何单位和个人都有保护南大港湿地的义务，对破坏湿地的行为有投诉、举报和制止的权利。
市、黄骅市人民政府及其林业草原主管部门和南大港产业园区管理委员会，应当建立监督举报制度，公开受理举报的电话、信箱或者网络平台等，为公众举报提供便利，并依法保护投诉人、举报人的合法权益。
投诉、举报事项应当自受理之日起六十日内办结；情况复杂的，经本部门负责人批准，可以适当延长，并告知投诉人、举报人；但是延长期限最多不超过三十日。
对破坏南大港湿地生态环境和资源，损害国家利益、社会公共利益的行为，检察机关、法律规定的其他机关和有关组织可以依法向人民法院提起诉讼。
期限余量 · 「自受理之日起六十日内」
-/
def left_ff8081819aedd494019b0249fffc129e := remaining .day 60
theorem rule_ff8081819aedd494019b0249fffc129e (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b0249fffc129e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819aedd494019b0249fffc129e .day 59, left_ff8081819aedd494019b0249fffc129e .day 60, left_ff8081819aedd494019b0249fffc129e .day 61, left_ff8081819aedd494019b0249fffc129e .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文
第二十九条　违反本条例规定，侵占、毁坏或者擅自移动地下水监测设施设备及其标志的，由水行政、自然资源、生态环境主管部门责令停止违法行为，限期采取补救措施，处三万元以上十万元以下罚款；逾期不采取补救措施的，由水行政、自然资源、生态环境主管部门组织补救，所需费用由违法行为人承担。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081818c24da9e018ca535b1366c78 := inBand 3000000 10000000
theorem rule_ff8081818c24da9e018ca535b1366c78 (fen : Nat) :
    fine_ff8081818c24da9e018ca535b1366c78 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca535b1366c78 2999999, fine_ff8081818c24da9e018ca535b1366c78 3000000, fine_ff8081818c24da9e018ca535b1366c78 10000000, fine_ff8081818c24da9e018ca535b1366c78 10000001) =
    (false, true, true, false) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文
第七十三条　市人民政府规章应当在公布后的三十日内报市人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff808181927f12760193b45d82b86156 := remaining .day 30
theorem rule_ff808181927f12760193b45d82b86156 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193b45d82b86156 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760193b45d82b86156 .day 29, left_ff808181927f12760193b45d82b86156 .day 30, left_ff808181927f12760193b45d82b86156 .day 31, left_ff808181927f12760193b45d82b86156 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第二十条　违反本条例规定，建筑垃圾消纳处置场所运营单位在运营期间擅自关闭或者拒绝消纳处置建筑垃圾的，由城市管理行政主管部门责令停止违法行为，限期改正，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808081752b7d4301756e17372f3f26 := inBand 2000000 5000000
theorem rule_ff808081752b7d4301756e17372f3f26 (fen : Nat) :
    fine_ff808081752b7d4301756e17372f3f26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808081752b7d4301756e17372f3f26 1999999, fine_ff808081752b7d4301756e17372f3f26 2000000, fine_ff808081752b7d4301756e17372f3f26 5000000, fine_ff808081752b7d4301756e17372f3f26 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第三十四条　违反本条例第十八条规定的，由城市绿化行政执法部门责令限期改正；逾期不改正的，处每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_2c90e5bb64fa831301657a39070b0a00 := inBand 10000 20000
theorem rule_2c90e5bb64fa831301657a39070b0a00 (fen : Nat) :
    fine_2c90e5bb64fa831301657a39070b0a00 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_2c90e5bb64fa831301657a39070b0a00 9999, fine_2c90e5bb64fa831301657a39070b0a00 10000, fine_2c90e5bb64fa831301657a39070b0a00 20000, fine_2c90e5bb64fa831301657a39070b0a00 20001) =
    (false, true, true, false) := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第十七条　违反本规定第十二条，大气污染物重点排放单位未编制重污染天气应急响应操作方案的，由生态环境主管部门责令限期改正；拒不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff80808177e75f8801790768f06c5fc0 := inBand 200000 1000000
theorem rule_ff80808177e75f8801790768f06c5fc0 (fen : Nat) :
    fine_ff80808177e75f8801790768f06c5fc0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808177e75f8801790768f06c5fc0 199999, fine_ff80808177e75f8801790768f06c5fc0 200000, fine_ff80808177e75f8801790768f06c5fc0 1000000, fine_ff80808177e75f8801790768f06c5fc0 1000001) =
    (false, true, true, false) := by decide

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文
第三十三条　违反本规定，擅自迁移、拆除大运河文化遗产保护名录中尚未核定公布为文物保护单位的不可移动文物，尚不构成犯罪的，由文化和旅游主管部门责令改正，造成严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818180a12d01818a8fbf3c646e := inBand 5000000 10000000
theorem rule_ff8081818180a12d01818a8fbf3c646e (fen : Nat) :
    fine_ff8081818180a12d01818a8fbf3c646e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818180a12d01818a8fbf3c646e 4999999, fine_ff8081818180a12d01818a8fbf3c646e 5000000, fine_ff8081818180a12d01818a8fbf3c646e 10000000, fine_ff8081818180a12d01818a8fbf3c646e 10000001) =
    (false, true, true, false) := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文
第十二条　快递企业或者其分支机构可以在乡镇（街道）、村（社区）、学校等特定区域直接设立或者合作开办快递末端网点，并应当自开办之日起20日内到市邮政管理部门备案。
快递末端网点经营多个快递品牌的，由各快递企业（分支机构）分别向市邮政管理部门进行备案。
期限余量 · 「自开办之日起20日内」
-/
def left_ff8080816ea248e7016ea6e29d382026 := remaining .day 20
theorem rule_ff8080816ea248e7016ea6e29d382026 (used : Nat) :
    (∃ r : Int, left_ff8080816ea248e7016ea6e29d382026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816ea248e7016ea6e29d382026 .day 19, left_ff8080816ea248e7016ea6e29d382026 .day 20, left_ff8080816ea248e7016ea6e29d382026 .day 21, left_ff8080816ea248e7016ea6e29d382026 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十七条　违反本条例规定，擅自从事填埋沟渠、填埋坑塘或者非因防洪需要的河道硬化、截弯取直等影响排水功能行为的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808181844232f70185761ff99c5c59 := inBand 2000000 5000000
theorem rule_ff808181844232f70185761ff99c5c59 (fen : Nat) :
    fine_ff808181844232f70185761ff99c5c59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181844232f70185761ff99c5c59 1999999, fine_ff808181844232f70185761ff99c5c59 2000000, fine_ff808181844232f70185761ff99c5c59 5000000, fine_ff808181844232f70185761ff99c5c59 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文
第二十四条　违反本条例规定，采取威胁、侮辱、推搡等方式打击报复劝阻人、投诉人和举报人的，由公安机关责令改正，并处五十元以上二百元以下罚款。
公民实施见义勇为、紧急现场救护、扶助等救助行为，被救助人及其近亲属故意隐瞒真相、捏造事实，企图牟取不正当利益，构成违反治安管理规定行为的,由公安机关依法处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817e008eb5017e051e977d0c44 := inBand 5000 20000
theorem rule_ff8081817e008eb5017e051e977d0c44 (fen : Nat) :
    fine_ff8081817e008eb5017e051e977d0c44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817e008eb5017e051e977d0c44 4999, fine_ff8081817e008eb5017e051e977d0c44 5000, fine_ff8081817e008eb5017e051e977d0c44 20000, fine_ff8081817e008eb5017e051e977d0c44 20001) =
    (false, true, true, false) := by decide

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文
第三十条　违反本条例规定，未按规定参加消除病媒生物活动或者病媒生物密度超出国家规定标准的单位，由卫生健康主管部门责令限期改正；逾期不改正的，给予警告，并可处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819014e99a019034b2129d3573 := inBand 50000 200000
theorem rule_ff8081819014e99a019034b2129d3573 (fen : Nat) :
    fine_ff8081819014e99a019034b2129d3573 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819014e99a019034b2129d3573 49999, fine_ff8081819014e99a019034b2129d3573 50000, fine_ff8081819014e99a019034b2129d3573 200000, fine_ff8081819014e99a019034b2129d3573 200001) =
    (false, true, true, false) := by decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文
第十四条　违反本规定第三条、第四条、第五条规定，在禁止燃放烟花爆竹的区域、地点、期间燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081817ac3a6dc017ac822c1c21987 := inBand 10000 50000
theorem rule_ff8081817ac3a6dc017ac822c1c21987 (fen : Nat) :
    fine_ff8081817ac3a6dc017ac822c1c21987 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081817ac3a6dc017ac822c1c21987 9999, fine_ff8081817ac3a6dc017ac822c1c21987 10000, fine_ff8081817ac3a6dc017ac822c1c21987 50000, fine_ff8081817ac3a6dc017ac822c1c21987 50001) =
    (false, true, true, false) := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第二十九条　违反本条例规定，畜禽养殖场、养殖小区、养殖户利用未经无害化处理的餐厨垃圾饲喂畜禽的，由市、县级环境卫生主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081818b287dfc018b45c012dc09d8 := inBand 10000000 100000000
theorem rule_ff8081818b287dfc018b45c012dc09d8 (fen : Nat) :
    fine_ff8081818b287dfc018b45c012dc09d8 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818b287dfc018b45c012dc09d8 9999999, fine_ff8081818b287dfc018b45c012dc09d8 10000000, fine_ff8081818b287dfc018b45c012dc09d8 100000000, fine_ff8081818b287dfc018b45c012dc09d8 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
