import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文
第三十一条　违反本实施办法第二十四条第五项规定造成环境污染的，对畜禽养殖规模以下、年出栏生猪超过十头或者折算为同等养殖量的其他畜禽的养殖户，由生态环境主管部门责令限期改正，逾期拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818c24da9e018ca5503e296d95 := inBand 300000 3000000
theorem rule_ff8081818c24da9e018ca5503e296d95 (fen : Nat) :
    fine_ff8081818c24da9e018ca5503e296d95 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca5503e296d95 299999, fine_ff8081818c24da9e018ca5503e296d95 300000, fine_ff8081818c24da9e018ca5503e296d95 3000000, fine_ff8081818c24da9e018ca5503e296d95 3000001) =
    (false, true, true, false) := by decide

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文
第三十六条　违反本条例第十一条规定，侵占、破坏传统地方戏剧的实物、资料、建（构）筑物和场所，尚不构成犯罪的，由市、县（市、区）人民政府文化行政主管部门责令改正，给予警告，可并处二千元以上二万元以下罚款；情节严重的，并处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817e581772017e8f2607a020dc := inBand 2000000 10000000
theorem rule_ff8081817e581772017e8f2607a020dc (fen : Nat) :
    fine_ff8081817e581772017e8f2607a020dc fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817e581772017e8f2607a020dc 1999999, fine_ff8081817e581772017e8f2607a020dc 2000000, fine_ff8081817e581772017e8f2607a020dc 10000000, fine_ff8081817e581772017e8f2607a020dc 10000001) =
    (false, true, true, false) := by decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文
第三十条　违反本条例第二十二条规定，擅自修剪树木的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff80818191d62db00191def79cfd1d3c := inBand 500000 1000000
theorem rule_ff80818191d62db00191def79cfd1d3c (fen : Nat) :
    fine_ff80818191d62db00191def79cfd1d3c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818191d62db00191def79cfd1d3c 499999, fine_ff80818191d62db00191def79cfd1d3c 500000, fine_ff80818191d62db00191def79cfd1d3c 1000000, fine_ff80818191d62db00191def79cfd1d3c 1000001) =
    (false, true, true, false) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文
第五十七条　违反本条例第十九条规定，由市、市辖区人民政府城市管理部门责令单位或者个人改正或者限期清除；拒不改正或者清除的，依法予以清除。可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808177e75f880178fd9bd45350cd := inBand 5000 20000
theorem rule_ff80808177e75f880178fd9bd45350cd (fen : Nat) :
    fine_ff80808177e75f880178fd9bd45350cd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808177e75f880178fd9bd45350cd 4999, fine_ff80808177e75f880178fd9bd45350cd 5000, fine_ff80808177e75f880178fd9bd45350cd 20000, fine_ff80808177e75f880178fd9bd45350cd 20001) =
    (false, true, true, false) := by decide

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文
第三十条　违反本条例第十一条第一款规定，擅自占用城市道路从事摆摊设点、堆放物品等行为的，由城市管理部门责令改正，拒不改正的，对个人处以五十元以上二百元以下的罚款，对单位处以五百元以上二千元以下的罚款。
违反本条例第十一条第二款规定，擅自挖掘、占用城市道路的，由城市道路主管部门责令停止违法行为，并恢复原状，处以二万元以下的罚款。
有前两款行为，影响道路交通安全活动的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_2c90e5ba65c68cf70167ee67ceff4a8a := inBand 5000 20000
theorem rule_2c90e5ba65c68cf70167ee67ceff4a8a (fen : Nat) :
    fine_2c90e5ba65c68cf70167ee67ceff4a8a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167ee67ceff4a8a 4999, fine_2c90e5ba65c68cf70167ee67ceff4a8a 5000, fine_2c90e5ba65c68cf70167ee67ceff4a8a 20000, fine_2c90e5ba65c68cf70167ee67ceff4a8a 20001) =
    (false, true, true, false) := by decide

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文
第四十八条　违反本条例第三十条规定，对环境卫生造成影响的，责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a0473a7d3e7d2b := inBand 50000 200000
theorem rule_ff8081819ff541ea01a0473a7d3e7d2b (fen : Nat) :
    fine_ff8081819ff541ea01a0473a7d3e7d2b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a0473a7d3e7d2b 49999, fine_ff8081819ff541ea01a0473a7d3e7d2b 50000, fine_ff8081819ff541ea01a0473a7d3e7d2b 200000, fine_ff8081819ff541ea01a0473a7d3e7d2b 200001) =
    (false, true, true, false) := by decide

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文
第二十一条　建设单位应当自建设项目竣工验收合格之日起15日内，将包含海绵设施建设的竣工验收资料报送有关行政主管部门备案。
期限余量 · 「自建设项目竣工验收合格之日起15日内」
-/
def left_ff80818188c8adb801890ba2a3406123 := remaining .day 15
theorem rule_ff80818188c8adb801890ba2a3406123 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb801890ba2a3406123 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188c8adb801890ba2a3406123 .day 14, left_ff80818188c8adb801890ba2a3406123 .day 15, left_ff80818188c8adb801890ba2a3406123 .day 16, left_ff80818188c8adb801890ba2a3406123 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文
第四十条　业主委员会违反本条例规定，有下列行为之一的，由城市管理主管部门按照下列规定予以处罚：
（一）违反本条例第二十二条第一款规定，以个人名义开立业主共有资金账户、将业主共有资金存入私人账户的，责令限期改正；逾期未改正的，对直接责任人员处三千元以上一万元以下罚款；有违法所得的，没收违法所得；给业主造成损失的，依法承担赔偿责任；
（二）违反本条例第二十三条第二款规定，拒绝或者阻碍对业主共有资金进行财务审计的，责令立即改正；拒不改正的，对直接责任人员处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081819014efb40190433c310b3003 := inBand 300000 1000000
theorem rule_ff8081819014efb40190433c310b3003 (fen : Nat) :
    fine_ff8081819014efb40190433c310b3003 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081819014efb40190433c310b3003 299999, fine_ff8081819014efb40190433c310b3003 300000, fine_ff8081819014efb40190433c310b3003 1000000, fine_ff8081819014efb40190433c310b3003 1000001) =
    (false, true, true, false) := by decide

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文
第四十二条　违反本条例第二十二条第一项、第二项、第四项、第五项规定的，投放管理责任人不履行或者不正确履行相应职责的，由城市管理主管部门责令限期改正；逾期拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181927f12760194061ee1872f9a := inBand 50000 200000
theorem rule_ff808181927f12760194061ee1872f9a (fen : Nat) :
    fine_ff808181927f12760194061ee1872f9a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f12760194061ee1872f9a 49999, fine_ff808181927f12760194061ee1872f9a 50000, fine_ff808181927f12760194061ee1872f9a 200000, fine_ff808181927f12760194061ee1872f9a 200001) =
    (false, true, true, false) := by decide

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文
第三十九条　违反本条例规定，擅自改建、扩建、迁移、拆除属于本条例第三条（一）（二）（三）项的红色资源并列入红色资源名录的，由有关主管部门按照各自职责责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181857bc62f01859b3f596e3f60 := inBand 5000000 50000000
theorem rule_ff808181857bc62f01859b3f596e3f60 (fen : Nat) :
    fine_ff808181857bc62f01859b3f596e3f60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181857bc62f01859b3f596e3f60 4999999, fine_ff808181857bc62f01859b3f596e3f60 5000000, fine_ff808181857bc62f01859b3f596e3f60 50000000, fine_ff808181857bc62f01859b3f596e3f60 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
